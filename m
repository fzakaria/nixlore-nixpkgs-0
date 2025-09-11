From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prosody: allow to specify http_external_url for http_file_share module
Date: Thu, 11 Sep 2025 04:42:40 +0000
Message-ID: <440660.c3277460099@nixpkgs.nixlore.dev>
In-Reply-To: <440660@nixpkgs.nixlore.dev>
References: <440660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440660#issuecomment-3277460099
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, wait, no, `http_file_share` has it's own subdomain, and other modules might need `http_external_url` defined in root as main domain (e.g. `mod_http_altconnect`), so it's still necessary to have it here.
