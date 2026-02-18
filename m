From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixtamal:_1.1.0_=E2=86=92_1.1.1?=
Date: Wed, 18 Feb 2026 12:39:07 +0000
Message-ID: <491000.c3920610015@nixpkgs.nixlore.dev>
In-Reply-To: <491000@nixpkgs.nixlore.dev>
References: <491000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491000#issuecomment-3920610015
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `cmdliner` 2 results in the following build-time error:

~~~
File "bin/cmd.ml", line 315, characters 33-36:
315 |                      const (fun glb -> Global.run ~env glb @@ run)
                                                         ^^^
Error: The value env has type (string -> string option) Cmdliner.Term.t
       but an expression was expected of type
         < cwd : Eio__.Fs.dir_ty Eio.Path.t; .. >
~~~
