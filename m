From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Sun, 12 Oct 2025 23:09:16 +0000
Message-ID: <449880.c3395452177@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3395452177
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're having this problem, and it is not because of Ollama, it's probably Steam. It's also currently broken because of this. Steam builds an FHS with rocBLAS, which uses hipBLASlt to build, as far as I understand.
