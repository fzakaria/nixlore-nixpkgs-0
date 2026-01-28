From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Wed, 28 Jan 2026 01:21:20 +0000
Message-ID: <448456.c3808428444@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3808428444
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  standard Nixpkgs 20.2.3 package works perfectly too! The two key steps that allowed me to launch it were unsetting Rusticl and specifying the LD_LIBRARY_PATH with a specific version of mesa

Just to clarify: if LD_LIBRARY_PATH for out-of-tree mesa is needed, it’s not working out-of-the-box. But there’s currently no trivial alternative, unfortunately. The crux of the problem is that: Nixpkgs mesa and Davinci’s mesa conflict.
