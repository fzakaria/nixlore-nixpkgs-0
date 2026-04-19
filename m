From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: enable vulkan support on darwin
Date: Sun, 19 Apr 2026 13:30:11 +0000
Message-ID: <462017.c4276004659@nixpkgs.nixlore.dev>
In-Reply-To: <462017@nixpkgs.nixlore.dev>
References: <462017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462017#issuecomment-4276004659
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa, I've discussed this with reckenrode and K900 and we've decided that we don't want to enable vulcan support by default as to not pull moltenvk and vulkan-loader into every gtk4 app's closure on Darwin. That said, let's just make it possible to build gtk4 with vulkan support on darwin so that apps that require it can use it
