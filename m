From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Fri, 06 Nov 2026 16:18:49 +0000
Message-ID: <545397.c6689644201@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6689644201
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little worried about the recent snowflake-cli updates though as recent minor versions carry quite a few breaking changes. How compatible are snowflake-cli versions with older snowflake-connector-python versions? Upstream seems to pin almost every dependency.

Some packages overpin and it's a major hassle (langchain/langgraph used to do this). They need active maintenance to keep working. I'm adopting the snowflake packages in #584076
