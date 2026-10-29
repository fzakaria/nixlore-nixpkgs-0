From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coin3d: add required library dependencies (GLU, FreeType, and Fontconfig)
Date: Thu, 29 Oct 2026 19:27:17 +0000
Message-ID: <580217.c6506317217@nixpkgs.nixlore.dev>
In-Reply-To: <580217@nixpkgs.nixlore.dev>
References: <580217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580217#issuecomment-6506317217
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrimmTheShrimp, 
- tbh I have no clear idea what do you mean, I thought coun3d is a non-separable freecad part, and these exact env vars control where libs are discovered... Or are there any other levers we can pull on our side to change the default lib paths?
- I did not check whether it should work without the .so.# suffixes, isn't it file paths?
  UPD: I checked: there are symlinks, so looks like we can omit version extensions and use `*.so`
