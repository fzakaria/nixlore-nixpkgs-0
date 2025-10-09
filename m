From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renderdoc+pyside2: Fix CMake 4 and add aarch64
Date: Thu, 09 Oct 2025 18:50:26 +0000
Message-ID: <449160.c3387123157@nixpkgs.nixlore.dev>
In-Reply-To: <449160@nixpkgs.nixlore.dev>
References: <449160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449160#issuecomment-3387123157
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra builds Darwin with `sandbox=false`, so the `sandbox=relaxed` result is fine.

If everything else looks good, ship it. :)
