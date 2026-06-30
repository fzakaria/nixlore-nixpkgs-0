From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onlyoffice-documentserver
Date: Tue, 30 Jun 2026 07:57:22 +0000
Message-ID: <536824.c4841162517@nixpkgs.nixlore.dev>
In-Reply-To: <536824@nixpkgs.nixlore.dev>
References: <536824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536824#issuecomment-4841162517
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this is definitely a wart in onlyoffice-documentserver. I'm embarassed I didn't notice it myself, I thought I had subscribed to hydra failures for the packages I maintain via nixpkgs-update-notify-bot , but apparently it needs an explicit nudge when packages are added (https://github.com/asymmetric/nixpkgs-update-notifier/issues/9).

I hope to PR a fix tonight.
