From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Wed, 16 Jul 2025 16:04:53 +0000
Message-ID: <425560.c3079285158@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3079285158
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: https://github.com/Aider-AI/aider/issues/4354

The question is whether this codepath is only failing in tests (due to the network resource not being available) or is it being called from user-facing code without proper checking?
