From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: change actionmailer arguments to fix sendmail
Date: Fri, 12 Jun 2026 12:48:52 +0000
Message-ID: <465655.c4691394346@nixpkgs.nixlore.dev>
In-Reply-To: <465655@nixpkgs.nixlore.dev>
References: <465655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465655#issuecomment-4691394346
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya

actionmailer still needs an array instead of an option string,
It would be really nice if this could work with system sendmail on NixOS and would not only linger in my repo :-)
