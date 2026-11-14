From: "mortymacs" <mortymacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Sat, 14 Nov 2026 13:49:25 +0000
Message-ID: <554125.c6878231018@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-6878231018
X-GitHub-Login: mortymacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@mortymacs](https://github.com/mortymacs) version `615.78.08` builds for me with the 7.3 kernel:
> 
> hardware.nvidia = {
>   open = true;
>   package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>     version = "615.78.08";
>     sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
>     sha256_aarch64 = "sha256-UHYBE1AYHoGgMfD9AS/jX+S+N8eCDWUft6qolK9Eejc=";
>     openSha256 = "sha256-HBINiOjL0ZJLIAJeNIBYHBnwgUXtNwPPtnFpAI1YwF4=";
>     settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
>     persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
>   };
> };
> 
> The wiki has a script to generate the hashes for specific driver versions: https://wiki.nixos.org/wiki/NVIDIA#Running_Specific_NVIDIA_Driver_Versions

Awesome! It works now!
I didn't know the script. Now I can use it 👍 
Thanks!
