From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: define cache directories
Date: Tue, 28 Jul 2026 08:50:46 +0000
Message-ID: <545924.c5101980339@nixpkgs.nixlore.dev>
In-Reply-To: <545924@nixpkgs.nixlore.dev>
References: <545924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545924#issuecomment-5101980339
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

technically yes, but I really doubt anyone started using this option, it refuses to evaluate unless `services.llama-cpp.enable` is also true and people who use llama-swap probably don't run llama-cpp directly.
