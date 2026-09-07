From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 13:09:34 +0000
Message-ID: <559623.c5571119509@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5571119509
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that's impressive, I didn't even mention what the mistake was and you already found it! Yeah, the patch is similar to that of mine. But the linking still fails on my machine: [error.log](https://github.com/user-attachments/files/31914294/error.log)

(Maybe setting `CMAKE_OSX_ARCHITECTURES` could help?)
