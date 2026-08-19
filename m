From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluesky-pds: Regular crashes from better_sqlite3
Date: Wed, 19 Aug 2026 08:52:14 +0000
Message-ID: <554101.c5339780360@nixpkgs.nixlore.dev>
In-Reply-To: <554101@nixpkgs.nixlore.dev>
References: <554101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554101#issuecomment-5339780360
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused from the update to nodejs 24.19.0. node has a potential fix up at https://github.com/nodejs/node/pull/65042. i got sent [this stack trace](https://tangled.org/strings/did:plc:3sk3ef72ac36w44kvr3ki5q7/3mta5hgkfz622) about 3 days ago. upstream is using nodejs_24 for the runtime but maybe we could compile bettersqlite3 with nodejs_22 or something
