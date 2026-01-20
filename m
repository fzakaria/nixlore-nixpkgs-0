From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bustedCheckHook: init
Date: Tue, 20 Jan 2026 13:56:16 +0000
Message-ID: <481930.c3773012611@nixpkgs.nixlore.dev>
In-Reply-To: <481930@nixpkgs.nixlore.dev>
References: <481930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481930#issuecomment-3773012611
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 all failures preexist this PR. I beleive : 
luajitPackages.lrexlib-gnu
luajitPackages.lua-cmsgpack
might be due to gcc bump. I will mark them as broken for luajit
