From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.8.3 -> 25.3.0
Date: Sun, 07 Dec 2025 18:56:46 +0000
Message-ID: <466097.c3622888950@nixpkgs.nixlore.dev>
In-Reply-To: <466097@nixpkgs.nixlore.dev>
References: <466097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466097#issuecomment-3622888950
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> overall it compiles and runs on x11, but I did tested it on wayland and it panicked due to a lack of wayland dependencies, maybe next weekend I can give you a hand figuring out how to get it to work under Wayland.

Thanks for the feedback !
I added the dependency for wayland and tested it. It should now run on wayland
