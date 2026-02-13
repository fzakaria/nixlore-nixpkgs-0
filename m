From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Fri, 13 Feb 2026 04:14:39 +0000
Message-ID: <489952.c3894761475@nixpkgs.nixlore.dev>
In-Reply-To: <489952@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#issuecomment-3894761475
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@allout58 It looks like ersatztv is suffering with the SDK update again because it's being really strict about diagnostics:

```
/build/source/ErsatzTV.FFmpeg/Pipeline/SoftwarePipelineBuilder.cs(190,17): error CA1873: Evaluation of this argument may be expensive and unnecessary if logging is disabled (https://learn.microsoft.com/dotnet/fundamentals/code-analysis/quality-rules/ca1873) [/build/source/ErsatzTV.FFmpeg/ErsatzTV.FFmpeg.csproj]
```

Any chance we can reduce that from pedantic level?  It might make sense on upstream CI, but not in nixpkgs.
