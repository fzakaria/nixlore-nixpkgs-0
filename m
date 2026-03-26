From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: tg_owt: 0-unstable-2025-12-12 -> 0-unstable-2026-03-09
Date: Thu, 26 Mar 2026 19:24:01 +0000
Message-ID: <503544.c4137625600@nixpkgs.nixlore.dev>
In-Reply-To: <503544@nixpkgs.nixlore.dev>
References: <503544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503544#issuecomment-4137625600
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao 
This is because these changes to upstream were made earlier (Nov 14 2025), i.e. before this package here have been updated to https://github.com/desktop-app/tg_owt/commit/d888bc3f79b4aa80333d8903410fa439db5f6696.
The patch should have been removed from here in https://github.com/NixOS/nixpkgs/commit/52f7ddcb4222fc6adbe25a8a90ccd3f2d3c768e8 in Feb 10 2026.

See 
https://github.com/desktop-app/tg_owt/compare/8d0f9d1cd6de2eb8d250f6721d6f4dd7e3622493..d888bc3f79b4aa80333d8903410fa439db5f6696
And 
https://github.com/desktop-app/tg_owt/compare/8d0f9d1cd6de2eb8d250f6721d6f4dd7e3622493..26068e29bfa8d74a9dc9c8f7f94172fafbc262b8
And PRs into the upstream I've referenced initially
