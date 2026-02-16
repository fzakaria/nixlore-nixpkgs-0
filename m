From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-02-08
Date: Mon, 16 Feb 2026 21:05:32 +0000
Message-ID: <488406.c3910506709@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406#issuecomment-3910506709
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] the eval/CI failure due to collision of staging* with master:
  @7c6f434c removed `cl-ana_dot_makeres` in 131418601897b01a6081b04acae3b878c341253b (on staging*)
  @philiptaron referenced it in bdd4fb50007147cd359b99da0d908b4d39f53e80 (on master)
