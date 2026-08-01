From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: 4.9.0.1 -> 4.10.0.0
Date: Sat, 01 Aug 2026 02:25:52 +0000
Message-ID: <547121.c5149210729@nixpkgs.nixlore.dev>
In-Reply-To: <547121@nixpkgs.nixlore.dev>
References: <547121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547121#issuecomment-5149210729
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed srsan by pinning the C++ standard, it was luckily less bad than it looked. all dependents of uhd are now building on x86_64-linux. that should be all the dependents fixes, at least on linux. looked through the other fixes you added doronbehar, and they look great, thank you so much for the simplifications and cleanups! again, sorry for not smoke testing dependents before (i missed that the standard version changes would affect dependents, as I'm not too familiar with the intricacies of C++ there), and i very much appreciate your help with cleaning them up <3
