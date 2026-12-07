From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Mon, 07 Dec 2026 13:12:20 +0000
Message-ID: <563157.c7483111528@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-7483111528
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/598757 open. As before 10.0 clears out most of the large scope changes needed. 
Following pr's can be made in short order
- `10.1` brings `llvm` changes, `migraphx` dependency on `rocmlir-triton` and potentially splitting the `hipblaslt` into a multipart tensile build. 
- `10.2` introduces no surprises and can be done mostly through the update script. 
- downstream packages can be updated somewhat independently
