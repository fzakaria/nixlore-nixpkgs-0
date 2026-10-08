From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: shaka-packager
Date: Thu, 08 Oct 2026 13:14:42 +0000
Message-ID: <571536.c6060683919@nixpkgs.nixlore.dev>
In-Reply-To: <571536@nixpkgs.nixlore.dev>
References: <571536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571536#issuecomment-6060683919
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error is unrelated to the mentioned PR but caused by the update to GCC 16 and the deprecation of `std::filesystem::u8path` in C++. The quickest solution is to disable the deprecation warning / not making it error (in the package definition, in nixpkgs, not locally in your system config :)
