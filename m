From: "cboecking" <cboecking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Tue, 02 Dec 2025 16:08:53 +0000
Message-ID: <458947.c3602819212@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#issuecomment-3602819212
X-GitHub-Login: cboecking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Aleksanaa! Applied your suggestion - now using `rustPlatform.bindgenHook` instead of manual libclang setup.
