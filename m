From: "yanmaani" <yanmaani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: Ensure that backend dir is set
Date: Sat, 20 Dec 2025 22:32:46 +0000
Message-ID: <461562.c3678172652@nixpkgs.nixlore.dev>
In-Reply-To: <461562@nixpkgs.nixlore.dev>
References: <461562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461562#issuecomment-3678172652
X-GitHub-Login: yanmaani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this works on my machine. Without this patch, I get a segfault; with it, I can transcribe audio.
