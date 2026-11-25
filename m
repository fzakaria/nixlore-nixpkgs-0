From: "EGuillemyn" <EGuillemyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clion,rider: can no longer be updated due to dependencies on unmaintained components
Date: Wed, 25 Nov 2026 19:28:15 +0000
Message-ID: <590447.c7172341079@nixpkgs.nixlore.dev>
In-Reply-To: <590447@nixpkgs.nixlore.dev>
References: <590447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590447#issuecomment-7172341079
X-GitHub-Login: EGuillemyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `libmsalruntime.so` is used as the MSAL broker in Rider for the interactive Microsoft/Azure sign-in. So this is used when NuGet needs Entra ID authentication, so when connecting to Azure Artifacts feeds for example.
