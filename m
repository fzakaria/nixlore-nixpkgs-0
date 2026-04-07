From: "depeo" <depeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sony-headphones-client: switch to maintained fork
Date: Tue, 07 Apr 2026 16:45:39 +0000
Message-ID: <507395.c4200726450@nixpkgs.nixlore.dev>
In-Reply-To: <507395@nixpkgs.nixlore.dev>
References: <507395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507395#issuecomment-4200726450
X-GitHub-Login: depeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was happy to see that there is an app for my Sony headphones, and I tried to getting a local derivation working, but I wasn't able to, it seems like the upstream has pinned an old version of imgui, I kept getting errors like this:

/build/source/client/Client.cpp:1392:61: error: 'struct ImGuiStyle' has no member named 'FontSizeBase'
It would be great to see a working derivation in nixpkgs.
