From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: bind /etc/egl to fix EGL on NVIDIA systems
Date: Sat, 24 Oct 2026 07:00:33 +0000
Message-ID: <578041.c6381198505@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041#issuecomment-6381198505
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhh, that seems wrong? We should not have anything in /etc/egl, and whatever is setting that up needs to move to /run/opengl-driver. Or are we talking about non-NixOS systems here?
