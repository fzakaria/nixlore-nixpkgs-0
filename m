From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia-container-toolkit: CDI generator may run before NVIDIA driver is loaded
Date: Wed, 15 Oct 2025 16:01:03 +0000
Message-ID: <451912.c3407198549@nixpkgs.nixlore.dev>
In-Reply-To: <451912@nixpkgs.nixlore.dev>
References: <451912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451912#issuecomment-3407198549
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ereslibre @ConnorBaker.

> @taha-yassine channels are a bit funny: are you using them for anything?

I set them up a long time ago while experimenting with NixOS, but I don't use them anymore.

> > The CDI generator service should reliably generate the NVIDIA CDI spec after the driver is loaded, without requiring manual intervention.
> 
> This can certainly be done, even on the cdi-generator script itself, I just have to check what indicates that the driver is loaded. If you happen to find out it will help a lot.

I honestly have no idea what the best approach for detecting when the driver is loaded would be as I'm not well versed in the subject.

For more context, this issue started happening a few months ago and I finally decided to report it, but I don’t know exactly what causes it. It consistently happens on every reboot.
