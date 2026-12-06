From: "HypertextEye" <HypertextEye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Sun, 06 Dec 2026 02:35:47 +0000
Message-ID: <589626.c7450056639@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7450056639
X-GitHub-Login: HypertextEye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With optional dependencies being prefixed to PATH, a terminal launched by luciole will have luciole's dependencies shadowing the system's packages. It is problematic here because, for example, luciole wants ffmpeg but a user may need ffmpeg-full.
