From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.afdko: 4.0.2 -> 5.0.1
Date: Thu, 16 Apr 2026 21:21:34 +0000
Message-ID: <510112.c4263494148@nixpkgs.nixlore.dev>
In-Reply-To: <510112@nixpkgs.nixlore.dev>
References: <510112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510112#issuecomment-4263494148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Do you know where the call to ``find_package(LibXml2 REQUIRED)`` is? I think that might be missing.~~

Edit: https://github.com/adobe-type-tools/afdko/blob/develop/third_party/LibXml2/CMakeLists.txt#L33
