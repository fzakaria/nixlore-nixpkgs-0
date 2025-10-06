From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Mon, 06 Oct 2025 09:03:09 +0000
Message-ID: <448456.c3370602832@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3370602832
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amarshall Looking at the logs I posted the both seem to be having issues with Qt, I wonder if it's best to target this: https://vfxplatform.com/ as that is what Blender and other VFX software target for stability, Resolve seems to only target RHL/RockyLinux, but they're basically one and the same.
