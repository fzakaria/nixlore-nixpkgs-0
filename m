From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 18:09:57 +0000
Message-ID: <514876.c4423475189@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4423475189
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514876`
Commit: [`4023517561def019139e3be68925ce0d72a7ce52`](https://github.com/NixOS/nixpkgs/commit/4023517561def019139e3be68925ce0d72a7ce52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4023517561def019139e3be68925ce0d72a7ce52..pull/514876/head))
Merge: [`6bd3c13fe2817d741e241c12195c5bf563eed9ff`](https://github.com/NixOS/nixpkgs/commit/6bd3c13fe2817d741e241c12195c5bf563eed9ff)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/25687476402

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cohomcalg
- frobby
- macaulay2
- mathic
- mathicgb
- memtailor
- topcom

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- cohomcalg
- frobby
- macaulay2
- mathic
- mathicgb
- memtailor
- topcom

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cohomcalg
- frobby

  :white_check_mark: 4 packages built:

- mathic
- mathicgb
- memtailor
- topcom

---

Error logs: `aarch64-darwin`

frobby
<pre>clang++: warning: argument unused during compilation: &#x27;-c&#x27; [-Wunused-command-line-argument]
clang++   -I /usr/local/include -Wno-uninitialized -Wno-unused-parameter -O2 -fPIC -c src/SquareFreeIdeal.cpp -o bin/shared/SquareFreeIdeal.o
clang++   -I /usr/local/include -Wno-uninitialized -Wno-unused-parameter -O2 -fPIC -MM -c src/InputConsumer.cpp &gt; bin/shared/InputConsumer.d.tmp
clang++: warning: argument unused during compilation: &#x27;-c&#x27; [-Wunused-command-line-argument]
clang++   -I /usr/local/include -Wno-uninitialized -Wno-unused-parameter -O2 -fPIC -MM -c src/SquareFreeIdeal.cpp &gt; bin/shared/SquareFreeIdeal.d.tmp
clang++: warning: argument unused during compilation: &#x27;-c&#x27; [-Wunused-command-line-argument]
clang++   -I /usr/local/include -Wno-uninitialized -Wno-unused-parameter -O2 -fPIC -MM -c src/LatticeAlgs.cpp &gt; bin/shared/LatticeAlgs.d.tmp
clang++: warning: argument unused during compilation: &#x27;-c&#x27; [-Wunused-command-line-argument]
rm -f bin/libfrobby.so
clang++  bin/shared/main.o  bin/shared/Action.o  bin/shared/IOParameters.o  bin/shared/IrreducibleDecomAction.o  bin/shared/fplllIO.o  bin/shared/IOHandler.o  bin/shared/fourti2.o  bin/shared/randomDataGenerators.o  bin/shared/MonosIOHandler.o  bin/shared/BigIdeal.o  bin/shared/TransformAction.o  bin/shared/Macaulay2IOHandler.o  bin/shared/NewMonosIOHandler.o  bin/shared/HelpAction.o  bin/shared/DynamicFrobeniusAction.o  bin/shared/dynamicFrobeniusAlgorithm.o  bin/shared/GenerateIdealAction.o  bin/shared/GenerateFrobeniusAction.o  bin/shared/intersect.o  bin/shared/FrobeniusAction.o  bin/shared/Facade.o  bin/shared/IOFacade.o  bin/shared/DynamicFrobeniusFacade.o  bin/shared/GenerateDataFacade.o  bin/shared/AnalyzeAction.o  bin/shared/IdealFacade.o  bin/shared/Parameter.o  bin/shared/ParameterGroup.o  bin/shared/IntegerParameter.o  bin/shared/SliceParameters.o  bin/shared/BoolParameter.o  bin/shared/Scanner.o  bin/shared/Partition.o  bin/shared/StringParameter.o  bin/shared/Term.o  bin/shared/TermTranslator.o  bin/shared/Timer.o  bin/shared/VarNames.o  bin/shared/LatticeFormatAction.o  bin/shared/Ideal.o  bin/shared/IntersectionAction.o  bin/shared/IntersectFacade.o  bin/shared/AssociatedPrimesAction.o  bin/shared/MsmSlice.o  bin/shared/IndependenceSplitter.o  bin/shared/Projection.o  bin/shared/MsmStrategy.o  bin/shared/lattice.o  bin/shared/LatticeFacade.o  bin/shared/DecomRecorder.o  bin/shared/TermGrader.o  bin/shared/Fourti2IOHandler.o  bin/shared/NullIOHandler.o  bin/shared/Minimizer.o  bin/shared/AlexanderDualAction.o  bin/shared/frobby.o  bin/shared/BigTermConsumer.o  bin/shared/TranslatingTermConsumer.o  bin/shared/HilbertAction.o  bin/shared/HilbertSlice.o  bin/shared/Polynomial.o  bin/shared/CanonicalCoefTermConsumer.o  bin/shared/HilbertStrategy.o  bin/shared/Slice.o  bin/shared/SliceStrategyCommon.o  bin/shared/DebugStrategy.o  bin/shared/OptimizeStrategy.o  bin/shared/SliceFacade.o  bin/shared/BigTermRecorder.o  bin/shared/CoCoA4IOHandler.o  bin/shared/SingularIOHandler.o  bin/shared/TotalDegreeCoefTermConsumer.o  bin/shared/BigPolynomial.o  bin/shared/CoefBigTermRecorder.o  bin/shared/PolyTransformAction.o  bin/shared/VarSorter.o  bin/shared/TermConsumer.o  bin/shared/NullTermConsumer.o  bin/shared/CoefTermConsumer.o  bin/shared/NullCoefTermConsumer.o  bin/shared/TranslatingCoefTermConsumer.o  bin/shared/PolynomialFacade.o  bin/shared/HilbertBasecase.o  bin/shared/HilbertIndependenceConsumer.o  bin/shared/SplitStrategy.o  bin/shared/CanonicalTermConsumer.o  bin/shared/StatisticsStrategy.o  bin/shared/TestAction.o  bin/shared/NameFactory.o  bin/shared/error.o  bin/shared/DebugAllocator.o  bin/shared/FrobbyStringStream.o  bin/shared/SliceStrategy.o  bin/shared/PrimaryDecomAction.o  bin/shared/IdealComparator.o  bin/shared/IrreducibleIdealSplitter.o  bin/shared/DataType.o  bin/shared/IdealConsolidator.o  bin/shared/CoefBigTermConsumer.o  bin/shared/PolynomialConsolidator.o  bin/shared/OptimizeAction.o  bin/shared/MaximalStandardAction.o  bin/shared/test/Test.o  bin/shared/test/TestCase.o  bin/shared/test/TestQualifier.o  bin/shared/test/TestRunner.o  bin/shared/test/TestSuite.o  bin/shared/test/TestVisitor.o  bin/shared/test/macroes.o  bin/shared/test/asserts.o  bin/shared/IdealFactory.o  bin/shared/PolynomialFactory.o  bin/shared/LatticeAnalyzeAction.o  bin/shared/SatBinomIdeal.o  bin/shared/SatBinomConsumer.o  bin/shared/SatBinomRecorder.o  bin/shared/CountingIOHandler.o  bin/shared/test/TestSorter.o  bin/shared/DimensionAction.o  bin/shared/SizeMaxIndepSetAlg.o  bin/shared/TaskEngine.o  bin/shared/Task.o  bin/shared/BigattiHilbertAlgorithm.o  bin/shared/BigattiState.o  bin/shared/ObjectCache.o  bin/shared/HashPolynomial.o  bin/shared/BigattiBaseCase.o  bin/shared/BigattiPivotStrategy.o  bin/shared/BigattiFacade.o  bin/shared/UniHashPolynomial.o  bin/shared/CommonParams.o  bin/shared/CliParams.o  bin/shared/SliceParams.o  bin/shared/SliceLikeParams.o  bin/shared/BigattiParams.o  bin/shared/IOHandlerImpl.o  bin/shared/IdealWriter.o  bin/shared/PolyWriter.o  bin/shared/IOHandlerCommon.o  bin/shared/CommonParamsHelper.o  bin/shared/ActionPrinter.o  bin/shared/ScarfHilbertAlgorithm.o  bin/shared/ScarfFacade.o  bin/shared/Deformer.o  bin/shared/IdealTree.o  bin/shared/TermPredicate.o  bin/shared/ScarfParams.o  bin/shared/IdealOrderer.o  bin/shared/TermExtra.o  bin/shared/display.o  bin/shared/Matrix.o  bin/shared/BigIntVector.o  bin/shared/ColumnPrinter.o  bin/shared/EulerAction.o  bin/shared/RawSquareFreeTerm.o  bin/shared/RawSquareFreeIdeal.o  bin/shared/PivotEulerAlg.o  bin/shared/EulerState.o  bin/shared/PivotStrategy.o  bin/shared/Arena.o  bin/shared/LocalArray.o  bin/shared/LatticeAlgs.o  bin/shared/InputConsumer.o  bin/shared/SquareFreeIdeal.o  -lgmpxx -lgmp -o bin/shared/frobby
clang++ -shared -Wl,-soname,libfrobby.so.1 \
-o bin/libfrobby.so.1.0.3  -lgmpxx -lgmp \
     bin/shared/Action.o  bin/shared/IOParameters.o  bin/shared/IrreducibleDecomAction.o  bin/shared/fplllIO.o  bin/shared/IOHandler.o  bin/shared/fourti2.o  bin/shared/randomDataGenerators.o  bin/shared/MonosIOHandler.o  bin/shared/BigIdeal.o  bin/shared/TransformAction.o  bin/shared/Macaulay2IOHandler.o  bin/shared/NewMonosIOHandler.o  bin/shared/HelpAction.o  bin/shared/DynamicFrobeniusAction.o  bin/shared/dynamicFrobeniusAlgorithm.o  bin/shared/GenerateIdealAction.o  bin/shared/GenerateFrobeniusAction.o  bin/shared/intersect.o  bin/shared/FrobeniusAction.o  bin/shared/Facade.o  bin/shared/IOFacade.o  bin/shared/DynamicFrobeniusFacade.o  bin/shared/GenerateDataFacade.o  bin/shared/AnalyzeAction.o  bin/shared/IdealFacade.o  bin/shared/Parameter.o  bin/shared/ParameterGroup.o  bin/shared/IntegerParameter.o  bin/shared/SliceParameters.o  bin/shared/BoolParameter.o  bin/shared/Scanner.o  bin/shared/Partition.o  bin/shared/StringParameter.o  bin/shared/Term.o  bin/shared/TermTranslator.o  bin/shared/Timer.o  bin/shared/VarNames.o  bin/shared/LatticeFormatAction.o  bin/shared/Ideal.o  bin/shared/IntersectionAction.o  bin/shared/IntersectFacade.o  bin/shared/AssociatedPrimesAction.o  bin/shared/MsmSlice.o  bin/shared/IndependenceSplitter.o  bin/shared/Projection.o  bin/shared/MsmStrategy.o  bin/shared/lattice.o  bin/shared/LatticeFacade.o  bin/shared/DecomRecorder.o  bin/shared/TermGrader.o  bin/shared/Fourti2IOHandler.o  bin/shared/NullIOHandler.o  bin/shared/Minimizer.o  bin/shared/AlexanderDualAction.o  bin/shared/frobby.o  bin/shared/BigTermConsumer.o  bin/shared/TranslatingTermConsumer.o  bin/shared/HilbertAction.o  bin/shared/HilbertSlice.o  bin/shared/Polynomial.o  bin/shared/CanonicalCoefTermConsumer.o  bin/shared/HilbertStrategy.o  bin/shared/Slice.o  bin/shared/SliceStrategyCommon.o  bin/shared/DebugStrategy.o  bin/shared/OptimizeStrategy.o  bin/shared/SliceFacade.o  bin/shared/BigTermRecorder.o  bin/shared/CoCoA4IOHandler.o  bin/shared/SingularIOHandler.o  bin/shared/TotalDegreeCoefTermConsumer.o  bin/shared/BigPolynomial.o  bin/shared/CoefBigTermRecorder.o  bin/shared/PolyTransformAction.o  bin/shared/VarSorter.o  bin/shared/TermConsumer.o  bin/shared/NullTermConsumer.o  bin/shared/CoefTermConsumer.o  bin/shared/NullCoefTermConsumer.o  bin/shared/TranslatingCoefTermConsumer.o  bin/shared/PolynomialFacade.o  bin/shared/HilbertBasecase.o  bin/shared/HilbertIndependenceConsumer.o  bin/shared/SplitStrategy.o  bin/shared/CanonicalTermConsumer.o  bin/shared/StatisticsStrategy.o  bin/shared/TestAction.o  bin/shared/NameFactory.o  bin/shared/error.o  bin/shared/DebugAllocator.o  bin/shared/FrobbyStringStream.o  bin/shared/SliceStrategy.o  bin/shared/PrimaryDecomAction.o  bin/shared/IdealComparator.o  bin/shared/IrreducibleIdealSplitter.o  bin/shared/DataType.o  bin/shared/IdealConsolidator.o  bin/shared/CoefBigTermConsumer.o  bin/shared/PolynomialConsolidator.o  bin/shared/OptimizeAction.o  bin/shared/MaximalStandardAction.o  bin/shared/test/Test.o  bin/shared/test/TestCase.o  bin/shared/test/TestQualifier.o  bin/shared/test/TestRunner.o  bin/shared/test/TestSuite.o  bin/shared/test/TestVisitor.o  bin/shared/test/macroes.o  bin/shared/test/asserts.o  bin/shared/IdealFactory.o  bin/shared/PolynomialFactory.o  bin/shared/LatticeAnalyzeAction.o  bin/shared/SatBinomIdeal.o  bin/shared/SatBinomConsumer.o  bin/shared/SatBinomRecorder.o  bin/shared/CountingIOHandler.o  bin/shared/test/TestSorter.o  bin/shared/DimensionAction.o  bin/shared/SizeMaxIndepSetAlg.o  bin/shared/TaskEngine.o  bin/shared/Task.o  bin/shared/BigattiHilbertAlgorithm.o  bin/shared/BigattiState.o  bin/shared/ObjectCache.o  bin/shared/HashPolynomial.o  bin/shared/BigattiBaseCase.o  bin/shared/BigattiPivotStrategy.o  bin/shared/BigattiFacade.o  bin/shared/UniHashPolynomial.o  bin/shared/CommonParams.o  bin/shared/CliParams.o  bin/shared/SliceParams.o  bin/shared/SliceLikeParams.o  bin/shared/BigattiParams.o  bin/shared/IOHandlerImpl.o  bin/shared/IdealWriter.o  bin/shared/PolyWriter.o  bin/shared/IOHandlerCommon.o  bin/shared/CommonParamsHelper.o  bin/shared/ActionPrinter.o  bin/shared/ScarfHilbertAlgorithm.o  bin/shared/ScarfFacade.o  bin/shared/Deformer.o  bin/shared/IdealTree.o  bin/shared/TermPredicate.o  bin/shared/ScarfParams.o  bin/shared/IdealOrderer.o  bin/shared/TermExtra.o  bin/shared/display.o  bin/shared/Matrix.o  bin/shared/BigIntVector.o  bin/shared/ColumnPrinter.o  bin/shared/EulerAction.o  bin/shared/RawSquareFreeTerm.o  bin/shared/RawSquareFreeIdeal.o  bin/shared/PivotEulerAlg.o  bin/shared/EulerState.o  bin/shared/PivotStrategy.o  bin/shared/Arena.o  bin/shared/LocalArray.o  bin/shared/LatticeAlgs.o  bin/shared/InputConsumer.o  bin/shared/SquareFreeIdeal.o -lgmp -lgmpxx
ld: unknown option: -soname
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:236: bin/libfrobby.so] Error 1
make: *** Waiting for unfinished jobs....
if [ -f bin/shared/frobby.exe ]; then \
      mv -f bin/shared/frobby.exe bin/shared/frobby; \
fi</pre>
