From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why would someone disable `security.enableWrappers`?
Date: Thu, 04 Jun 2026 13:01:37 +0000
Message-ID: <518955.c4622380884@nixpkgs.nixlore.dev>
In-Reply-To: <518955@nixpkgs.nixlore.dev>
References: <518955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518955#issuecomment-4622380884
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling wrappers on a "normal" interactive system using PAM is actually a goal of mine, and will be made possible using `account-utils` (https://github.com/thkukuk/account-utils, https://github.com/NixOS/nixpkgs/pull/453557). SUID binaries are a not insignificant attack surface, and i actually already run my servers with wrappers disabled.
