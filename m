From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Mon, 08 Dec 2025 15:51:12 +0000
Message-ID: <461327.c3627637883@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3627637883
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure your final toString in the environment function is really needed

I had some issues with the way the `anything` type is defined, that is why I had to map bools to strings. I hacked it together quickly, by using snippets from previous projects. I am not sure if this is the correct way, so additional input would be good!

I would wait until `go 1.25.5` gets merged, so beszel will be updated to `0.17.0`: https://nixpk.gs/pr-tracker.html?pr=467201 or https://nixpkgs-tracker.ocfox.me/?pr=467201
