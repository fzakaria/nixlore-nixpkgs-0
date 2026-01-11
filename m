From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Sun, 11 Jan 2026 16:16:52 +0000
Message-ID: <478145.c3734923736@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-3734923736
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And
```
Failed TestCardigannHtmlAsync [187 ms]
  Error Message:
     Expected: 2023
  But was:  2024

  Stack Trace:
     at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync() in ./Jackett.Test/Common/Indexers/CardigannIndexerHtmlTests.cs:line 57
   at NUnit.Framework.Internal.TaskAwaitAdapter.GenericAdapter`1.BlockUntilCompleted()
   at NUnit.Framework.Internal.MessagePumpStrategy.NoMessagePumpStrategy.WaitForCompletion(AwaitAdapter awaiter)
   at NUnit.Framework.Internal.AsyncToSyncAdapter.Await(Func`1 invoke)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.RunTestMethod(TestExecutionContext context)
   at NUnit.Framework.Internal.Commands.TestMethodCommand.Execute(TestExecutionContext context)
   at NUnit.Framework.Internal.Execution.SimpleWorkItem.<>c__DisplayClass4_0.<PerformWork>b__0()
   at NUnit.Framework.Internal.ContextUtils.<>c__DisplayClass1_0`1.<DoIsolated>b__0(Object _)

1)    at Jackett.Test.Common.Indexers.CardigannIndexerHtmlTests.TestCardigannHtmlAsync() in ./Jackett.Test/Common/Indexers/CardigannIndexerHtmlTests.cs:line 57
   at System.Runtime.CompilerServices.AsyncTaskMethodBuilder`1.AsyncStateMachineBox`1.ExecutionContextCallback(Object s)
```
cc @nyanloutre @purcell
