From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim-classic: init at 8.3.0
Date: Sat, 08 Aug 2026 20:36:28 +0000
Message-ID: <530282.c5228016482@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282#issuecomment-5228016482
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't explicit dependencies necessary? Vim

stdenv contains quite a lot of that already. The idea of stdenv is to provide a "common" C development environment.
