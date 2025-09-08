From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: add hiprt support
Date: Mon, 08 Sep 2025 15:31:33 +0000
Message-ID: <441142.c3266860443@nixpkgs.nixlore.dev>
In-Reply-To: <441142@nixpkgs.nixlore.dev>
References: <441142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441142#issuecomment-3266860443
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may need to tell the blender build what GPU architectures it needs to support.

The `AMD_LOG_LEVEL` env var can sometimes find useful info if the problem is happening within HIP/ROCm. It can be set between 0 and 5, 5 is most logging.
