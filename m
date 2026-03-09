From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Mon, 09 Mar 2026 17:46:41 +0000
Message-ID: <498169.c4025635271@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4025635271
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output of `VK_LOADER_DEBUG=driver vulkaninfo --summary`:
[vulkaninfo.txt](https://github.com/user-attachments/files/25849598/vulkaninfo.txt)

The `/run/opengl-driver/` directory doesn't exist on my machine.
