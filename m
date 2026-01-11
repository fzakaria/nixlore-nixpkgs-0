From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Sun, 11 Jan 2026 20:52:57 +0000
Message-ID: <452012.c3735791473@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-3735791473
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why that is tbh. It should just put the lib outpath into the pkg-config path instead of the out outpath (or at the very least both).

A hunch I have is that it may have to do with lib also being present in the out outpath. A handful of packages have a udev output but I'm actually not sure that even works in NixOS.
