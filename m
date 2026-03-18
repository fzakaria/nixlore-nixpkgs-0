From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport release-25.11] dotnet: march 2026 releases
Date: Wed, 18 Mar 2026 00:57:31 +0000
Message-ID: <500779.c4078941149@nixpkgs.nixlore.dev>
In-Reply-To: <500779@nixpkgs.nixlore.dev>
References: <500779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500779#issuecomment-4078941149
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clr loader issues are sus. According to my research that means that the Python function (`example_netstandard`) was patched. clr loader certainly does not do that.

Maybe `@pytest.fixture(scope="session")` does something
