From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: fix cmake include path
Date: Sat, 19 Jul 2025 12:36:56 +0000
Message-ID: <426650.c3092329271@nixpkgs.nixlore.dev>
In-Reply-To: <426650@nixpkgs.nixlore.dev>
References: <426650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426650#issuecomment-3092329271
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that #424658 incorrectly replaces `_IMPORT_PREFIX` with `$dev`.

`_IMPORT_PREFIX` is also used to discover the location of the shared objects, which reside in `$out`.

This PR only patches the include directory, which I believe is the correct way.
