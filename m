From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Tue, 28 Jul 2026 13:26:16 +0000
Message-ID: <530702.c5104738353@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-5104738353
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the testing. Vulkan backend is known broken and should be fixed in https://github.com/NixOS/nixpkgs/pull/542237, and will be in the next staging merge; you should also be able to start with `blender --gpu-backend opengl` to avoid having to delete the userpref.
