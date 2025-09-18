From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 18 Sep 2025 17:08:27 +0000
Message-ID: <443122.c3308608251@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3308608251
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw for me, the main appeal was that we put the somewhat common part of the make flags into a single place which would've helped a few months ago when we had to change this and to have a way to "roll out" changes easier if something on that end changes.

This can be achieved with a `preConfigure` hook that appends to the Make flags, right? We can include that hook in the shared kernel module dependencies list. (But also AFAICT the builder here does not do that?)
