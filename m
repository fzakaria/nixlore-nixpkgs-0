From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mlt:_gate_frei0r/LADSPA_env_vars_to_Linux,_use_?= =?utf-8?q?--replace-fail_in_post=E2=80=A6?=
Date: Fri, 01 May 2026 14:17:15 +0000
Message-ID: <513428.c4359713570@nixpkgs.nixlore.dev>
In-Reply-To: <513428@nixpkgs.nixlore.dev>
References: <513428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513428#issuecomment-4359713570
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

calling `wrapProgram` twice is not optimal. Consider gating `enableJackrack` on `isLinux`
