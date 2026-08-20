From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: remove unnecessary env variable outside of env
Date: Thu, 20 Aug 2026 05:22:16 +0000
Message-ID: <554438.c5351723092@nixpkgs.nixlore.dev>
In-Reply-To: <554438@nixpkgs.nixlore.dev>
References: <554438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554438#issuecomment-5351723092
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine without specifying the environment variable. `ldd` seems to be the same. I think we can just drop it?
