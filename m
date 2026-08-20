From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: remove unnecessary env variable outside of env
Date: Thu, 20 Aug 2026 05:19:52 +0000
Message-ID: <554438.c5351706874@nixpkgs.nixlore.dev>
In-Reply-To: <554438@nixpkgs.nixlore.dev>
References: <554438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554438#issuecomment-5351706874
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the script was supplying that environment variable, and everything was working fine previously, do we even need to specify it in the derivation? Building right now to test that. Not sure I completely understand what's going on with this.
