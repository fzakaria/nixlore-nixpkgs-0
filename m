From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-libclc: init at 22.1.8.3, use in mesa
Date: Thu, 06 Aug 2026 15:15:22 +0000
Message-ID: <549754.c5206780520@nixpkgs.nixlore.dev>
In-Reply-To: <549754@nixpkgs.nixlore.dev>
References: <549754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549754#issuecomment-5206780520
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is generally not going to be validated for Mesa then; mesa-libclc will be used for Khronos conformance submissions, so it's preferable for OpenCL-with-Mesa usage specifically. I am not really expecting any other things to need libclc though.
