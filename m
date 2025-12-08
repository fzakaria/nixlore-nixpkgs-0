From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy{,Packages}: move into python Packages
Date: Mon, 08 Dec 2025 18:06:50 +0000
Message-ID: <468955.c3628360774@nixpkgs.nixlore.dev>
In-Reply-To: <468955@nixpkgs.nixlore.dev>
References: <468955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468955#issuecomment-3628360774
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am missing some context. I can see from the diff that it is moving things, but what is the goal of the move, why is `buildPythonPackage` more suitable for Mopidy than `buildPythonApplication`? I maintain a few Python libraries in Nixpkgs, and I adopted `mopidy-local` here, but I am not super familiar with the details of how complex Python packages are handled in Nixpkgs. A brief overview of why this approach makes sense, or some pointers to more information, would be helpful for me to be able to review this.
