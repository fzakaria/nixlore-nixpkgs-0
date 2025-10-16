From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: Deprecate botan2
Date: Thu, 16 Oct 2025 10:05:26 +0000
Message-ID: <445861.c3410133080@nixpkgs.nixlore.dev>
In-Reply-To: <445861@nixpkgs.nixlore.dev>
References: <445861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445861#issuecomment-3410133080
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I can quickly move botan2 inside Monotone (and keep it in a let) so that no other use cases with larger functionality coverage is possible. Would it help?

I think this would be a good idea so that we can get rid of botan2 and treat monotone as a specially maintained package. Otherwise, we probably won't be able to get rid of it at all.
