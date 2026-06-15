From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Mon, 15 Jun 2026 21:09:45 +0000
Message-ID: <531960.c4712464658@nixpkgs.nixlore.dev>
In-Reply-To: <531960@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#issuecomment-4712464658
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed it to check for Darwin instead of using `config.cudaSupport`. I also updated the commit message.
