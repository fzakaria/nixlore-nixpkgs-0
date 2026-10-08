From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapv: 0.2.1.3 -> 1.1.2.0
Date: Thu, 08 Oct 2026 03:42:09 +0000
Message-ID: <571443.c6051707854@nixpkgs.nixlore.dev>
In-Reply-To: <571443@nixpkgs.nixlore.dev>
References: <571443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571443#issuecomment-6051707854
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not able to build ffmpeg because it would require building 400+ deps including rustc and a bunch of other compilers. Should be fine though, and hoping this doesn't change the rebuild counts too much(but ffmpeg changing means this is gonna rebuild a lot of stuff already :upside_down_face: )
