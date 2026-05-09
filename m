From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp: upstream and nixpkgs repo inconsistencies
Date: Sat, 09 May 2026 15:06:17 +0000
Message-ID: <518404.c4412824751@nixpkgs.nixlore.dev>
In-Reply-To: <518404@nixpkgs.nixlore.dev>
References: <518404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518404#issuecomment-4412824751
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a side note, even if our derivation were to be a verbatim copy of the upstream one, I'd still expect our maintainers to validate the quality of the package in nixpkgs context, which may be different from the upstream one.

This is a given, this is a shortcut not a cure all. I test all the packages I maintain directly before I push the changes for review.

Current cards on the table, we don't have a clear path forward. There is compromises no matter which one we pick.

I've also opened an issue here to hear what the upstream maintainers think about this issue: https://github.com/ggml-org/llama.cpp/issues/22872

I presume neither repo wants to be on the short end of the stick so to speak.
