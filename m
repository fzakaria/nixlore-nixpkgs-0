From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable vulkan support on darwin
Date: Sun, 19 Apr 2026 13:52:34 +0000
Message-ID: <462017.c4276044867@nixpkgs.nixlore.dev>
In-Reply-To: <462017@nixpkgs.nixlore.dev>
References: <462017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462017#issuecomment-4276044867
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further discussion with @reckenrode, it seems like enabling this by default is okay, since the default renderer is still GL and you need to explicitly force vulkan with `GSK_RENDERER=vulkan`
