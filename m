From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: 7.0.20 -> 7.0.27
Date: Tue, 07 Oct 2025 12:04:24 +0000
Message-ID: <434196.c3376584441@nixpkgs.nixlore.dev>
In-Reply-To: <434196@nixpkgs.nixlore.dev>
References: <434196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434196#issuecomment-3376584441
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `package.nix` passes a single version to both Linux and Darwin builds. I guess the simplest fix is to define two versions  and pass each explicitly in the respective `callPackage`.
