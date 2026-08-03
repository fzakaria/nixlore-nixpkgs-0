From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shotcut: fix build on darwin
Date: Mon, 03 Aug 2026 21:48:16 +0000
Message-ID: <548583.c5172114310@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583#issuecomment-5172114310
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh I don't think changing to a local rename to -custom is an option here due to MLT being more of a Framework/Library type of package that many programs use. This likely fixes Shotcut but breaks anything else that doesn't conform to the new -custom Frei0r or opencv
