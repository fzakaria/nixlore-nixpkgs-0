From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Dbus connection error
Date: Sun, 27 Sep 2026 10:46:20 +0000
Message-ID: <567313.c5855160708@nixpkgs.nixlore.dev>
In-Reply-To: <567313@nixpkgs.nixlore.dev>
References: <567313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567313#issuecomment-5855160708
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that the second PR you linked did cause issues, and got reverted. Are you running from a system that is nixpkgs prior to that revert, perhaps?

@jmbaur Indeed, updating nixpkgs has fixed the issue. 

Actually, the referenced commit seems to be the culprit of causing the second PR to have failed, but I'll report the issue elsewhere. Thanks.
