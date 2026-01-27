From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkFont: init builder (also migrate fonts as proof-of-concept)
Date: Tue, 27 Jan 2026 13:06:45 +0000
Message-ID: <483493.c3805126908@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493#issuecomment-3805126908
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel pretty strongly that "make" is the right word here, on the contrary specifically because this *isn't* doing a real build step, it's not like I'm calling this buildFontFamily or something. 

doing this as a hook is an interesting idea, and I think installFonts works better as a name for that hook, for whatever reason that feels different/fine. I know even less about hooks than I do about writing builders though (and I suck at the logic part of bash), so if people want to pivot direction on this it might take me a while
