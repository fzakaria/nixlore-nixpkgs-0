From: "danfinlay" <danfinlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bambu-studio
Date: Mon, 20 Oct 2025 04:16:54 +0000
Message-ID: <451897.c3420483119@nixpkgs.nixlore.dev>
In-Reply-To: <451897@nixpkgs.nixlore.dev>
References: <451897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451897#issuecomment-3420483119
X-GitHub-Login: danfinlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me. I suspect raising the cmake version flag might fix this? Something like:
```
cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
```
?
