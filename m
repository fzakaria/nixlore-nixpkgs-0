From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: versionCheckHook: cannot set empty `versionCheckProgramArg`
Date: Wed, 25 Mar 2026 05:50:57 +0000
Message-ID: <503136.c4123980502@nixpkgs.nixlore.dev>
In-Reply-To: <503136@nixpkgs.nixlore.dev>
References: <503136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503136#issuecomment-4123980502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I don't really understand what the purpose of separating versionCheckProgram and versionCheckProgramArg into two arguments is.

`versionCheckProgram` defaults to `meta.mainProgram`.
