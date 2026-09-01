From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Tue, 01 Sep 2026 03:57:38 +0000
Message-ID: <526315.c5488671822@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#issuecomment-5488671822
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased.
- Added a NixOS option to select fonts, which overwrites `fonts.packages` when used. Per suggestion in https://github.com/NixOS/nixpkgs/pull/526315#issuecomment-5434605183
- Modified the regular expression which selects font files, to be case-insensitive.
